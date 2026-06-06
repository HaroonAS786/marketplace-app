import { db } from "../data/store";

export const listCategories = () =>
  [...db.categories.values()].sort((a, b) => a.name.localeCompare(b.name));
