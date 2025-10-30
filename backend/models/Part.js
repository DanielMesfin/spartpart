const mongoose = require('mongoose');

const PartSchema = new mongoose.Schema(
  {
    name: {
      type: String,
      required: [true, 'Please add a part name'],
      trim: true,
      maxlength: [100, 'Name cannot be more than 100 characters'],
    },
    description: {
      type: String,
      required: [true, 'Please add a description'],
    },
    price: {
      type: Number,
      required: [true, 'Please add a price'],
      min: [0, 'Price must be a positive number'],
    },
    category: {
      type: String,
      required: [true, 'Please add a category'],
      enum: [
        'engine',
        'brakes',
        'suspension',
        'electrical',
        'exhaust',
        'interior',
        'exterior',
        'other',
      ],
    },
    brand: {
      type: String,
      required: [true, 'Please add a brand'],
    },
    model: {
      type: String,
      required: [true, 'Please add a car model'],
    },
    year: {
      type: Number,
      required: [true, 'Please add a year'],
    },
    stock: {
      type: Number,
      required: [true, 'Please add stock quantity'],
      min: [0, 'Stock cannot be negative'],
    },
    image: {
      type: String,
      default: 'no-photo.jpg',
    },
    rating: {
      type: Number,
      min: [1, 'Rating must be at least 1'],
      max: [5, 'Rating cannot be more than 5'],
    },
    isFeatured: {
      type: Boolean,
      default: false,
    },
    user: {
      type: mongoose.Schema.ObjectId,
      ref: 'User',
      required: true,
    },
  },
  {
    timestamps: true,
    toJSON: { virtuals: true },
    toObject: { virtuals: true },
  }
);

// Create a compound index for better search performance
PartSchema.index({ name: 'text', description: 'text', brand: 'text', model: 'text' });

// Reverse populate with virtuals
PartSchema.virtual('reviews', {
  ref: 'Review',
  localField: '_id',
  foreignField: 'part',
  justOne: false,
});

// Cascade delete reviews when a part is deleted
PartSchema.pre('remove', async function (next) {
  await this.model('Review').deleteMany({ part: this._id });
  next();
});

module.exports = mongoose.model('Part', PartSchema);
