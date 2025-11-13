-- Add description to table
EXEC sp_addextendedproperty
    @name = 'MS_Description'
    @value = 'Stores customer details'
    @level0type = 'Schema', @level0name = 'Sales',
    @level1type = 'Table', @level1name = 'Clients'

-- View the property
SELECT *
FROM fn_listextendedproperty(
    'MS_Description',
    'Schema', 'Sales',
    'Table', 'Customers',
    NULL, NULL
);

-- Remove it
EXEC sp_dropextendedproperty
    @name = 'MS_Description'
    @level0type = 'N_Schema', level0name = 'Sales'
    @level1type = 'Table', level1name = 'Clients'