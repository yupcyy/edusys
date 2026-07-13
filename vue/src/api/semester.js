import { pureGet} from "@/common/ajax";
export const getSemesterList = () => pureGet("/semester/list");